import PropTypes from 'prop-types';
import StyledButton from './StyledButton';
import { baseUrl } from './UserList';

const ButtonUpdate = ({ id, updatedData, onUpdateSuccess }) => {
    const handleUpdate = async () => {
        try {
            const response = await fetch(`${baseUrl}/${id}`, {
                method: 'PUT',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(updatedData)
            });
            if (!response.ok) throw new Error(`HTTP hiba: ${response.status}`);
            console.log('Update successful:', await response.json());
            if (onUpdateSuccess) onUpdateSuccess();
        } catch (error) {
            console.error('Error updating user:', error);
        }
    };

    return (
        <StyledButton $variant="update" onClick={handleUpdate}>
            &#x270e; Update
        </StyledButton>
    );
};

ButtonUpdate.propTypes = {
    id: PropTypes.number.isRequired,
    updatedData: PropTypes.object.isRequired,
    onUpdateSuccess: PropTypes.func,
};

export default ButtonUpdate;
